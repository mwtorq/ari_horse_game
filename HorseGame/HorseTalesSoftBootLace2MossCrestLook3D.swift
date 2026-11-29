import SceneKit
import UIKit

/// Soft HT SoftBootLace2MossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLace2MossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGCBlooms(on: root)
        addIGCStems(on: root)
        addIGCLeaves(on: root)
        addIGCBees(on: root)
        addIGCDew(on: root)
        addIGCGrass(on: root)
        addIGCButterfly(on: root)
        addIGCStone(on: root)
        addIGCSoil(on: root)
        addIGCCloth(on: root)
        addIGCBase(on: root)
        addIGCShadow(on: root)
        polishSoftBootLace2MossCrestMaterials(on: root)
    }

    private static func addIGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLace2MossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGCStems(on root: SCNNode) {
        if root.childNode(withName: "htIGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLace2MossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLace2MossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGCBees(on root: SCNNode) {
        if root.childNode(withName: "htIGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLace2MossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGCDew(on root: SCNNode) {
        if root.childNode(withName: "htIGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLace2MossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLace2MossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLace2MossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGCStone(on root: SCNNode) {
        if root.childNode(withName: "htIGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLace2MossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLace2MossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLace2MossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGCBase(on root: SCNNode) {
        if root.childNode(withName: "htIGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLace2MossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLace2MossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLace2MossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
