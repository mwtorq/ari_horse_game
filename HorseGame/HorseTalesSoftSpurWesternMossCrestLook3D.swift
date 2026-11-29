import SceneKit
import UIKit

/// Soft HT SoftSpurWesternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurWesternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLMBlooms(on: root)
        addFLMStems(on: root)
        addFLMLeaves(on: root)
        addFLMBees(on: root)
        addFLMDew(on: root)
        addFLMGrass(on: root)
        addFLMButterfly(on: root)
        addFLMStone(on: root)
        addFLMSoil(on: root)
        addFLMCloth(on: root)
        addFLMBase(on: root)
        addFLMShadow(on: root)
        polishSoftSpurWesternMossCrestMaterials(on: root)
    }

    private static func addFLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurWesternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLMStems(on root: SCNNode) {
        if root.childNode(withName: "htFLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurWesternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurWesternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLMBees(on root: SCNNode) {
        if root.childNode(withName: "htFLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurWesternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLMDew(on root: SCNNode) {
        if root.childNode(withName: "htFLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurWesternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurWesternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurWesternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLMStone(on root: SCNNode) {
        if root.childNode(withName: "htFLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurWesternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurWesternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurWesternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLMBase(on root: SCNNode) {
        if root.childNode(withName: "htFLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurWesternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurWesternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurWesternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
