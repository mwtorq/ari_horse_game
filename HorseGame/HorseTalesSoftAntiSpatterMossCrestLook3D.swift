import SceneKit
import UIKit

/// Soft HT SoftAntiSpatterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntiSpatterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIOBlooms(on: root)
        addEIOStems(on: root)
        addEIOLeaves(on: root)
        addEIOBees(on: root)
        addEIODew(on: root)
        addEIOGrass(on: root)
        addEIOButterfly(on: root)
        addEIOStone(on: root)
        addEIOSoil(on: root)
        addEIOCloth(on: root)
        addEIOBase(on: root)
        addEIOShadow(on: root)
        polishSoftAntiSpatterMossCrestMaterials(on: root)
    }

    private static func addEIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntiSpatterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIOStems(on root: SCNNode) {
        if root.childNode(withName: "htEIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntiSpatterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntiSpatterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIOBees(on root: SCNNode) {
        if root.childNode(withName: "htEIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntiSpatterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIODew(on root: SCNNode) {
        if root.childNode(withName: "htEIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntiSpatterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntiSpatterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntiSpatterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIOStone(on root: SCNNode) {
        if root.childNode(withName: "htEIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntiSpatterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSpatterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSpatterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIOBase(on root: SCNNode) {
        if root.childNode(withName: "htEIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSpatterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSpatterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntiSpatterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
