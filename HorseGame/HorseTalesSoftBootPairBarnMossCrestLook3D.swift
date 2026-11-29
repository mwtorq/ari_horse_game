import SceneKit
import UIKit

/// Soft HT SoftBootPairBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootPairBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFTBlooms(on: root)
        addIFTStems(on: root)
        addIFTLeaves(on: root)
        addIFTBees(on: root)
        addIFTDew(on: root)
        addIFTGrass(on: root)
        addIFTButterfly(on: root)
        addIFTStone(on: root)
        addIFTSoil(on: root)
        addIFTCloth(on: root)
        addIFTBase(on: root)
        addIFTShadow(on: root)
        polishSoftBootPairBarnMossCrestMaterials(on: root)
    }

    private static func addIFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootPairBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFTStems(on root: SCNNode) {
        if root.childNode(withName: "htIFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootPairBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootPairBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFTBees(on root: SCNNode) {
        if root.childNode(withName: "htIFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootPairBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFTDew(on root: SCNNode) {
        if root.childNode(withName: "htIFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootPairBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootPairBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootPairBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFTStone(on root: SCNNode) {
        if root.childNode(withName: "htIFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootPairBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootPairBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootPairBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFTBase(on root: SCNNode) {
        if root.childNode(withName: "htIFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootPairBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootPairBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootPairBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
