import SceneKit
import UIKit

/// Soft HT SoftShirtPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKPBlooms(on: root)
        addIKPStems(on: root)
        addIKPLeaves(on: root)
        addIKPBees(on: root)
        addIKPDew(on: root)
        addIKPGrass(on: root)
        addIKPButterfly(on: root)
        addIKPStone(on: root)
        addIKPSoil(on: root)
        addIKPCloth(on: root)
        addIKPBase(on: root)
        addIKPShadow(on: root)
        polishSoftShirtPegBarnMossCrestMaterials(on: root)
    }

    private static func addIKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKPStems(on root: SCNNode) {
        if root.childNode(withName: "htIKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKPBees(on root: SCNNode) {
        if root.childNode(withName: "htIKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKPDew(on root: SCNNode) {
        if root.childNode(withName: "htIKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKPStone(on root: SCNNode) {
        if root.childNode(withName: "htIKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKPBase(on root: SCNNode) {
        if root.childNode(withName: "htIKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
