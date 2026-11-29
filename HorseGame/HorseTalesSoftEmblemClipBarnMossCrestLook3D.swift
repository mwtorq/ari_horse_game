import SceneKit
import UIKit

/// Soft HT SoftEmblemClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUPBlooms(on: root)
        addJUPStems(on: root)
        addJUPLeaves(on: root)
        addJUPBees(on: root)
        addJUPDew(on: root)
        addJUPGrass(on: root)
        addJUPButterfly(on: root)
        addJUPStone(on: root)
        addJUPSoil(on: root)
        addJUPCloth(on: root)
        addJUPBase(on: root)
        addJUPShadow(on: root)
        polishSoftEmblemClipBarnMossCrestMaterials(on: root)
    }

    private static func addJUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUPStems(on root: SCNNode) {
        if root.childNode(withName: "htJUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUPBees(on root: SCNNode) {
        if root.childNode(withName: "htJUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUPDew(on root: SCNNode) {
        if root.childNode(withName: "htJUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUPStone(on root: SCNNode) {
        if root.childNode(withName: "htJUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUPBase(on root: SCNNode) {
        if root.childNode(withName: "htJUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
