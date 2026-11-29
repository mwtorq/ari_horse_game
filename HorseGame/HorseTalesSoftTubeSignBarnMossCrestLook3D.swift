import SceneKit
import UIKit

/// Soft HT SoftTubeSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRTBlooms(on: root)
        addJRTStems(on: root)
        addJRTLeaves(on: root)
        addJRTBees(on: root)
        addJRTDew(on: root)
        addJRTGrass(on: root)
        addJRTButterfly(on: root)
        addJRTStone(on: root)
        addJRTSoil(on: root)
        addJRTCloth(on: root)
        addJRTBase(on: root)
        addJRTShadow(on: root)
        polishSoftTubeSignBarnMossCrestMaterials(on: root)
    }

    private static func addJRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRTStems(on root: SCNNode) {
        if root.childNode(withName: "htJRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRTBees(on root: SCNNode) {
        if root.childNode(withName: "htJRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRTDew(on root: SCNNode) {
        if root.childNode(withName: "htJRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRTStone(on root: SCNNode) {
        if root.childNode(withName: "htJRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRTBase(on root: SCNNode) {
        if root.childNode(withName: "htJRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
