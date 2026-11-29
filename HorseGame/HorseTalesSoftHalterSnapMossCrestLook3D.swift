import SceneKit
import UIKit

/// Soft HT SoftHalterSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHROBlooms(on: root)
        addHROStems(on: root)
        addHROLeaves(on: root)
        addHROBees(on: root)
        addHRODew(on: root)
        addHROGrass(on: root)
        addHROButterfly(on: root)
        addHROStone(on: root)
        addHROSoil(on: root)
        addHROCloth(on: root)
        addHROBase(on: root)
        addHROShadow(on: root)
        polishSoftHalterSnapMossCrestMaterials(on: root)
    }

    private static func addHROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHROStems(on root: SCNNode) {
        if root.childNode(withName: "htHROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHROBees(on root: SCNNode) {
        if root.childNode(withName: "htHROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRODew(on root: SCNNode) {
        if root.childNode(withName: "htHRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHROGrass(on root: SCNNode) {
        if root.childNode(withName: "htHROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHROStone(on root: SCNNode) {
        if root.childNode(withName: "htHROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHROSoil(on root: SCNNode) {
        if root.childNode(withName: "htHROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHROCloth(on root: SCNNode) {
        if root.childNode(withName: "htHROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHROBase(on root: SCNNode) {
        if root.childNode(withName: "htHROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHROShadow(on root: SCNNode) {
        if root.childNode(withName: "htHROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHROShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
