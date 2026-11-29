import SceneKit
import UIKit

/// Soft HT SoftSpurEnglishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurEnglishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLLBlooms(on: root)
        addFLLStems(on: root)
        addFLLLeaves(on: root)
        addFLLBees(on: root)
        addFLLDew(on: root)
        addFLLGrass(on: root)
        addFLLButterfly(on: root)
        addFLLStone(on: root)
        addFLLSoil(on: root)
        addFLLCloth(on: root)
        addFLLBase(on: root)
        addFLLShadow(on: root)
        polishSoftSpurEnglishMossCrestMaterials(on: root)
    }

    private static func addFLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurEnglishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLLStems(on root: SCNNode) {
        if root.childNode(withName: "htFLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurEnglishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurEnglishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLLBees(on root: SCNNode) {
        if root.childNode(withName: "htFLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurEnglishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLLDew(on root: SCNNode) {
        if root.childNode(withName: "htFLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurEnglishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurEnglishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurEnglishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLLStone(on root: SCNNode) {
        if root.childNode(withName: "htFLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurEnglishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurEnglishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurEnglishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLLBase(on root: SCNNode) {
        if root.childNode(withName: "htFLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurEnglishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurEnglishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurEnglishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
