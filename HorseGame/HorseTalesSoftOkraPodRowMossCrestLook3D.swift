import SceneKit
import UIKit

/// Soft HT SoftOkraPodRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOkraPodRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJTBlooms(on: root)
        addAJTStems(on: root)
        addAJTLeaves(on: root)
        addAJTBees(on: root)
        addAJTDew(on: root)
        addAJTGrass(on: root)
        addAJTButterfly(on: root)
        addAJTStone(on: root)
        addAJTSoil(on: root)
        addAJTCloth(on: root)
        addAJTBase(on: root)
        addAJTShadow(on: root)
        polishSoftOkraPodRowMossCrestMaterials(on: root)
    }

    private static func addAJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOkraPodRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJTStems(on root: SCNNode) {
        if root.childNode(withName: "htAJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOkraPodRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOkraPodRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJTBees(on root: SCNNode) {
        if root.childNode(withName: "htAJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOkraPodRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJTDew(on root: SCNNode) {
        if root.childNode(withName: "htAJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOkraPodRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOkraPodRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOkraPodRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJTStone(on root: SCNNode) {
        if root.childNode(withName: "htAJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOkraPodRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOkraPodRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOkraPodRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJTBase(on root: SCNNode) {
        if root.childNode(withName: "htAJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOkraPodRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOkraPodRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOkraPodRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
