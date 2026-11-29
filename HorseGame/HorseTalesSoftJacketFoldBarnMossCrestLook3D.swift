import SceneKit
import UIKit

/// Soft HT SoftJacketFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJPBlooms(on: root)
        addIJPStems(on: root)
        addIJPLeaves(on: root)
        addIJPBees(on: root)
        addIJPDew(on: root)
        addIJPGrass(on: root)
        addIJPButterfly(on: root)
        addIJPStone(on: root)
        addIJPSoil(on: root)
        addIJPCloth(on: root)
        addIJPBase(on: root)
        addIJPShadow(on: root)
        polishSoftJacketFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJPStems(on root: SCNNode) {
        if root.childNode(withName: "htIJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJPBees(on root: SCNNode) {
        if root.childNode(withName: "htIJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJPDew(on root: SCNNode) {
        if root.childNode(withName: "htIJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJPStone(on root: SCNNode) {
        if root.childNode(withName: "htIJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJPBase(on root: SCNNode) {
        if root.childNode(withName: "htIJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
