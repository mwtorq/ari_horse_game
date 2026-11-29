import SceneKit
import UIKit

/// Soft HT SoftForePunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForePunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDTBlooms(on: root)
        addCDTStems(on: root)
        addCDTLeaves(on: root)
        addCDTBees(on: root)
        addCDTDew(on: root)
        addCDTGrass(on: root)
        addCDTButterfly(on: root)
        addCDTStone(on: root)
        addCDTSoil(on: root)
        addCDTCloth(on: root)
        addCDTBase(on: root)
        addCDTShadow(on: root)
        polishSoftForePunchMossCrestMaterials(on: root)
    }

    private static func addCDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softForePunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDTStems(on root: SCNNode) {
        if root.childNode(withName: "htCDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softForePunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softForePunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDTBees(on root: SCNNode) {
        if root.childNode(withName: "htCDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softForePunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDTDew(on root: SCNNode) {
        if root.childNode(withName: "htCDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softForePunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softForePunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softForePunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDTStone(on root: SCNNode) {
        if root.childNode(withName: "htCDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softForePunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softForePunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softForePunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDTBase(on root: SCNNode) {
        if root.childNode(withName: "htCDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softForePunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softForePunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForePunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
