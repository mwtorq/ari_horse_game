import SceneKit
import UIKit

/// Soft HT SoftViseGripClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViseGripClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUTBlooms(on: root)
        addEUTStems(on: root)
        addEUTLeaves(on: root)
        addEUTBees(on: root)
        addEUTDew(on: root)
        addEUTGrass(on: root)
        addEUTButterfly(on: root)
        addEUTStone(on: root)
        addEUTSoil(on: root)
        addEUTCloth(on: root)
        addEUTBase(on: root)
        addEUTShadow(on: root)
        polishSoftViseGripClampMossCrestMaterials(on: root)
    }

    private static func addEUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softViseGripClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUTStems(on root: SCNNode) {
        if root.childNode(withName: "htEUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softViseGripClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softViseGripClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUTBees(on root: SCNNode) {
        if root.childNode(withName: "htEUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softViseGripClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUTDew(on root: SCNNode) {
        if root.childNode(withName: "htEUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softViseGripClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softViseGripClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softViseGripClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUTStone(on root: SCNNode) {
        if root.childNode(withName: "htEUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softViseGripClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViseGripClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViseGripClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUTBase(on root: SCNNode) {
        if root.childNode(withName: "htEUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViseGripClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViseGripClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViseGripClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
