import SceneKit
import UIKit

/// Soft HT SoftBreechesTanBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesTanBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIINBlooms(on: root)
        addIINStems(on: root)
        addIINLeaves(on: root)
        addIINBees(on: root)
        addIINDew(on: root)
        addIINGrass(on: root)
        addIINButterfly(on: root)
        addIINStone(on: root)
        addIINSoil(on: root)
        addIINCloth(on: root)
        addIINBase(on: root)
        addIINShadow(on: root)
        polishSoftBreechesTanBarnMossCrestMaterials(on: root)
    }

    private static func addIINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesTanBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIINStems(on root: SCNNode) {
        if root.childNode(withName: "htIINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesTanBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesTanBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIINBees(on root: SCNNode) {
        if root.childNode(withName: "htIINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesTanBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIINDew(on root: SCNNode) {
        if root.childNode(withName: "htIINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesTanBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIINGrass(on root: SCNNode) {
        if root.childNode(withName: "htIINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesTanBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesTanBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIINStone(on root: SCNNode) {
        if root.childNode(withName: "htIINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesTanBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIINSoil(on root: SCNNode) {
        if root.childNode(withName: "htIINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesTanBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIINCloth(on root: SCNNode) {
        if root.childNode(withName: "htIINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesTanBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIINBase(on root: SCNNode) {
        if root.childNode(withName: "htIINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesTanBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIINShadow(on root: SCNNode) {
        if root.childNode(withName: "htIINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIINShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesTanBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesTanBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
