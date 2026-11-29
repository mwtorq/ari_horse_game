import SceneKit
import UIKit

/// Soft HT SoftCrosscutSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrosscutSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCTBlooms(on: root)
        addDCTStems(on: root)
        addDCTLeaves(on: root)
        addDCTBees(on: root)
        addDCTDew(on: root)
        addDCTGrass(on: root)
        addDCTButterfly(on: root)
        addDCTStone(on: root)
        addDCTSoil(on: root)
        addDCTCloth(on: root)
        addDCTBase(on: root)
        addDCTShadow(on: root)
        polishSoftCrosscutSawMossCrestMaterials(on: root)
    }

    private static func addDCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrosscutSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCTStems(on root: SCNNode) {
        if root.childNode(withName: "htDCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrosscutSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrosscutSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCTBees(on root: SCNNode) {
        if root.childNode(withName: "htDCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrosscutSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCTDew(on root: SCNNode) {
        if root.childNode(withName: "htDCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrosscutSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrosscutSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrosscutSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCTStone(on root: SCNNode) {
        if root.childNode(withName: "htDCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrosscutSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrosscutSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrosscutSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCTBase(on root: SCNNode) {
        if root.childNode(withName: "htDCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrosscutSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrosscutSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrosscutSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
