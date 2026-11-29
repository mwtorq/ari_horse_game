import SceneKit
import UIKit

/// Soft HT SoftOxyAcetyleneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxyAcetyleneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWTBlooms(on: root)
        addEWTStems(on: root)
        addEWTLeaves(on: root)
        addEWTBees(on: root)
        addEWTDew(on: root)
        addEWTGrass(on: root)
        addEWTButterfly(on: root)
        addEWTStone(on: root)
        addEWTSoil(on: root)
        addEWTCloth(on: root)
        addEWTBase(on: root)
        addEWTShadow(on: root)
        polishSoftOxyAcetyleneMossCrestMaterials(on: root)
    }

    private static func addEWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxyAcetyleneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWTStems(on root: SCNNode) {
        if root.childNode(withName: "htEWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxyAcetyleneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxyAcetyleneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWTBees(on root: SCNNode) {
        if root.childNode(withName: "htEWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxyAcetyleneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWTDew(on root: SCNNode) {
        if root.childNode(withName: "htEWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxyAcetyleneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxyAcetyleneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxyAcetyleneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWTStone(on root: SCNNode) {
        if root.childNode(withName: "htEWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxyAcetyleneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxyAcetyleneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxyAcetyleneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWTBase(on root: SCNNode) {
        if root.childNode(withName: "htEWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxyAcetyleneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxyAcetyleneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxyAcetyleneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
