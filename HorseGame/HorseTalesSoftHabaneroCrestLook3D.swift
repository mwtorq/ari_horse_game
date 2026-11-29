import SceneKit
import UIKit

/// Soft HT SoftHabaneroCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHabaneroCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHadBlooms(on: root)
        addHadStems(on: root)
        addHadLeaves(on: root)
        addHadBees(on: root)
        addHadDew(on: root)
        addHadGrass(on: root)
        addHadButterfly(on: root)
        addHadStone(on: root)
        addHadSoil(on: root)
        addHadCloth(on: root)
        addHadBase(on: root)
        addHadShadow(on: root)
        polishSoftHabaneroCrestMaterials(on: root)
    }

    private static func addHadBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHadBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHabaneroCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHadStems(on root: SCNNode) {
        if root.childNode(withName: "htHadStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHabaneroCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHadLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHadLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHabaneroCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHadBees(on root: SCNNode) {
        if root.childNode(withName: "htHadBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHabaneroCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHadDew(on root: SCNNode) {
        if root.childNode(withName: "htHadDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHabaneroCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHadGrass(on root: SCNNode) {
        if root.childNode(withName: "htHadGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHabaneroCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHadButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHadButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHabaneroCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHadStone(on root: SCNNode) {
        if root.childNode(withName: "htHadStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHabaneroCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHadSoil(on root: SCNNode) {
        if root.childNode(withName: "htHadSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHabaneroCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHadCloth(on root: SCNNode) {
        if root.childNode(withName: "htHadCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHabaneroCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHadBase(on root: SCNNode) {
        if root.childNode(withName: "htHadBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHabaneroCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHadShadow(on root: SCNNode) {
        if root.childNode(withName: "htHadShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHadShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHabaneroCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHabaneroCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
