import SceneKit
import UIKit

/// Soft HT SoftFillerRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFillerRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJABlooms(on: root)
        addEJAStems(on: root)
        addEJALeaves(on: root)
        addEJABees(on: root)
        addEJADew(on: root)
        addEJAGrass(on: root)
        addEJAButterfly(on: root)
        addEJAStone(on: root)
        addEJASoil(on: root)
        addEJACloth(on: root)
        addEJABase(on: root)
        addEJAShadow(on: root)
        polishSoftFillerRodMossCrestMaterials(on: root)
    }

    private static func addEJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFillerRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJAStems(on root: SCNNode) {
        if root.childNode(withName: "htEJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFillerRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFillerRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJABees(on root: SCNNode) {
        if root.childNode(withName: "htEJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFillerRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJADew(on root: SCNNode) {
        if root.childNode(withName: "htEJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFillerRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFillerRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFillerRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJAStone(on root: SCNNode) {
        if root.childNode(withName: "htEJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFillerRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJASoil(on root: SCNNode) {
        if root.childNode(withName: "htEJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFillerRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJACloth(on root: SCNNode) {
        if root.childNode(withName: "htEJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFillerRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJABase(on root: SCNNode) {
        if root.childNode(withName: "htEJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFillerRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFillerRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFillerRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
