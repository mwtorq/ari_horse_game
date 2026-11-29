import SceneKit
import UIKit

/// Soft HT SoftMartingaleWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYPBlooms(on: root)
        addHYPStems(on: root)
        addHYPLeaves(on: root)
        addHYPBees(on: root)
        addHYPDew(on: root)
        addHYPGrass(on: root)
        addHYPButterfly(on: root)
        addHYPStone(on: root)
        addHYPSoil(on: root)
        addHYPCloth(on: root)
        addHYPBase(on: root)
        addHYPShadow(on: root)
        polishSoftMartingaleWashMossCrestMaterials(on: root)
    }

    private static func addHYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYPStems(on root: SCNNode) {
        if root.childNode(withName: "htHYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYPBees(on root: SCNNode) {
        if root.childNode(withName: "htHYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYPDew(on root: SCNNode) {
        if root.childNode(withName: "htHYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYPStone(on root: SCNNode) {
        if root.childNode(withName: "htHYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYPBase(on root: SCNNode) {
        if root.childNode(withName: "htHYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
