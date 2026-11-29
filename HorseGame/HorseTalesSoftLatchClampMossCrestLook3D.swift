import SceneKit
import UIKit

/// Soft HT SoftLatchClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatchClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHABlooms(on: root)
        addEHAStems(on: root)
        addEHALeaves(on: root)
        addEHABees(on: root)
        addEHADew(on: root)
        addEHAGrass(on: root)
        addEHAButterfly(on: root)
        addEHAStone(on: root)
        addEHASoil(on: root)
        addEHACloth(on: root)
        addEHABase(on: root)
        addEHAShadow(on: root)
        polishSoftLatchClampMossCrestMaterials(on: root)
    }

    private static func addEHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatchClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHAStems(on root: SCNNode) {
        if root.childNode(withName: "htEHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatchClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatchClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHABees(on root: SCNNode) {
        if root.childNode(withName: "htEHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatchClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHADew(on root: SCNNode) {
        if root.childNode(withName: "htEHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatchClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatchClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatchClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHAStone(on root: SCNNode) {
        if root.childNode(withName: "htEHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatchClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHASoil(on root: SCNNode) {
        if root.childNode(withName: "htEHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatchClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHACloth(on root: SCNNode) {
        if root.childNode(withName: "htEHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatchClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHABase(on root: SCNNode) {
        if root.childNode(withName: "htEHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatchClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatchClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatchClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
