import SceneKit
import UIKit

/// Soft HT SoftVetiverRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetiverRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGTBlooms(on: root)
        addAGTStems(on: root)
        addAGTLeaves(on: root)
        addAGTBees(on: root)
        addAGTDew(on: root)
        addAGTGrass(on: root)
        addAGTButterfly(on: root)
        addAGTStone(on: root)
        addAGTSoil(on: root)
        addAGTCloth(on: root)
        addAGTBase(on: root)
        addAGTShadow(on: root)
        polishSoftVetiverRowMossCrestMaterials(on: root)
    }

    private static func addAGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetiverRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGTStems(on root: SCNNode) {
        if root.childNode(withName: "htAGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetiverRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetiverRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGTBees(on root: SCNNode) {
        if root.childNode(withName: "htAGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetiverRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGTDew(on root: SCNNode) {
        if root.childNode(withName: "htAGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetiverRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetiverRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetiverRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGTStone(on root: SCNNode) {
        if root.childNode(withName: "htAGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetiverRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetiverRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetiverRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGTBase(on root: SCNNode) {
        if root.childNode(withName: "htAGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetiverRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetiverRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetiverRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
