import SceneKit
import UIKit

/// Soft HT SoftCompostBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompostBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPTBlooms(on: root)
        addAPTStems(on: root)
        addAPTLeaves(on: root)
        addAPTBees(on: root)
        addAPTDew(on: root)
        addAPTGrass(on: root)
        addAPTButterfly(on: root)
        addAPTStone(on: root)
        addAPTSoil(on: root)
        addAPTCloth(on: root)
        addAPTBase(on: root)
        addAPTShadow(on: root)
        polishSoftCompostBinMossCrestMaterials(on: root)
    }

    private static func addAPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompostBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPTStems(on root: SCNNode) {
        if root.childNode(withName: "htAPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompostBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompostBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPTBees(on root: SCNNode) {
        if root.childNode(withName: "htAPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompostBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPTDew(on root: SCNNode) {
        if root.childNode(withName: "htAPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompostBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompostBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompostBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPTStone(on root: SCNNode) {
        if root.childNode(withName: "htAPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompostBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompostBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompostBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPTBase(on root: SCNNode) {
        if root.childNode(withName: "htAPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompostBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompostBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompostBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
