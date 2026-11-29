import SceneKit
import UIKit

/// Soft HT SoftLungeLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVTBlooms(on: root)
        addAVTStems(on: root)
        addAVTLeaves(on: root)
        addAVTBees(on: root)
        addAVTDew(on: root)
        addAVTGrass(on: root)
        addAVTButterfly(on: root)
        addAVTStone(on: root)
        addAVTSoil(on: root)
        addAVTCloth(on: root)
        addAVTBase(on: root)
        addAVTShadow(on: root)
        polishSoftLungeLineMossCrestMaterials(on: root)
    }

    private static func addAVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVTStems(on root: SCNNode) {
        if root.childNode(withName: "htAVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVTBees(on root: SCNNode) {
        if root.childNode(withName: "htAVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVTDew(on root: SCNNode) {
        if root.childNode(withName: "htAVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVTStone(on root: SCNNode) {
        if root.childNode(withName: "htAVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungeLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungeLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVTBase(on root: SCNNode) {
        if root.childNode(withName: "htAVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungeLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungeLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
