import SceneKit
import UIKit

/// Soft HT SoftCurryLeafRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurryLeafRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGPBlooms(on: root)
        addAGPStems(on: root)
        addAGPLeaves(on: root)
        addAGPBees(on: root)
        addAGPDew(on: root)
        addAGPGrass(on: root)
        addAGPButterfly(on: root)
        addAGPStone(on: root)
        addAGPSoil(on: root)
        addAGPCloth(on: root)
        addAGPBase(on: root)
        addAGPShadow(on: root)
        polishSoftCurryLeafRowMossCrestMaterials(on: root)
    }

    private static func addAGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurryLeafRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGPStems(on root: SCNNode) {
        if root.childNode(withName: "htAGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurryLeafRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurryLeafRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGPBees(on root: SCNNode) {
        if root.childNode(withName: "htAGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurryLeafRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGPDew(on root: SCNNode) {
        if root.childNode(withName: "htAGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurryLeafRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurryLeafRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurryLeafRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGPStone(on root: SCNNode) {
        if root.childNode(withName: "htAGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurryLeafRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurryLeafRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurryLeafRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGPBase(on root: SCNNode) {
        if root.childNode(withName: "htAGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurryLeafRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurryLeafRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurryLeafRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
