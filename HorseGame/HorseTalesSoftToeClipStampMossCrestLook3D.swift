import SceneKit
import UIKit

/// Soft HT SoftToeClipStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToeClipStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFCBlooms(on: root)
        addCFCStems(on: root)
        addCFCLeaves(on: root)
        addCFCBees(on: root)
        addCFCDew(on: root)
        addCFCGrass(on: root)
        addCFCButterfly(on: root)
        addCFCStone(on: root)
        addCFCSoil(on: root)
        addCFCCloth(on: root)
        addCFCBase(on: root)
        addCFCShadow(on: root)
        polishSoftToeClipStampMossCrestMaterials(on: root)
    }

    private static func addCFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softToeClipStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFCStems(on root: SCNNode) {
        if root.childNode(withName: "htCFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softToeClipStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softToeClipStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFCBees(on root: SCNNode) {
        if root.childNode(withName: "htCFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softToeClipStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFCDew(on root: SCNNode) {
        if root.childNode(withName: "htCFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softToeClipStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softToeClipStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softToeClipStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFCStone(on root: SCNNode) {
        if root.childNode(withName: "htCFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softToeClipStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeClipStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeClipStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFCBase(on root: SCNNode) {
        if root.childNode(withName: "htCFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeClipStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeClipStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToeClipStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
