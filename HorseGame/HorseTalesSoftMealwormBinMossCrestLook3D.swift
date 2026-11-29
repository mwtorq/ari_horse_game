import SceneKit
import UIKit

/// Soft HT SoftMealwormBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMealwormBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGTBlooms(on: root)
        addBGTStems(on: root)
        addBGTLeaves(on: root)
        addBGTBees(on: root)
        addBGTDew(on: root)
        addBGTGrass(on: root)
        addBGTButterfly(on: root)
        addBGTStone(on: root)
        addBGTSoil(on: root)
        addBGTCloth(on: root)
        addBGTBase(on: root)
        addBGTShadow(on: root)
        polishSoftMealwormBinMossCrestMaterials(on: root)
    }

    private static func addBGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMealwormBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGTStems(on root: SCNNode) {
        if root.childNode(withName: "htBGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMealwormBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMealwormBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGTBees(on root: SCNNode) {
        if root.childNode(withName: "htBGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMealwormBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGTDew(on root: SCNNode) {
        if root.childNode(withName: "htBGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMealwormBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMealwormBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMealwormBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGTStone(on root: SCNNode) {
        if root.childNode(withName: "htBGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMealwormBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMealwormBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMealwormBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGTBase(on root: SCNNode) {
        if root.childNode(withName: "htBGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMealwormBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMealwormBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMealwormBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
