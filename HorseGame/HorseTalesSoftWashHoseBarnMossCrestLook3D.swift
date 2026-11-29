import SceneKit
import UIKit

/// Soft HT SoftWashHoseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashHoseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRTBlooms(on: root)
        addFRTStems(on: root)
        addFRTLeaves(on: root)
        addFRTBees(on: root)
        addFRTDew(on: root)
        addFRTGrass(on: root)
        addFRTButterfly(on: root)
        addFRTStone(on: root)
        addFRTSoil(on: root)
        addFRTCloth(on: root)
        addFRTBase(on: root)
        addFRTShadow(on: root)
        polishSoftWashHoseBarnMossCrestMaterials(on: root)
    }

    private static func addFRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashHoseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRTStems(on root: SCNNode) {
        if root.childNode(withName: "htFRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashHoseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashHoseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRTBees(on root: SCNNode) {
        if root.childNode(withName: "htFRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashHoseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRTDew(on root: SCNNode) {
        if root.childNode(withName: "htFRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashHoseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashHoseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashHoseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRTStone(on root: SCNNode) {
        if root.childNode(withName: "htFRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashHoseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashHoseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashHoseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRTBase(on root: SCNNode) {
        if root.childNode(withName: "htFRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashHoseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashHoseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashHoseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
