import SceneKit
import UIKit

/// Soft HT SoftMedalPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQQBlooms(on: root)
        addIQQStems(on: root)
        addIQQLeaves(on: root)
        addIQQBees(on: root)
        addIQQDew(on: root)
        addIQQGrass(on: root)
        addIQQButterfly(on: root)
        addIQQStone(on: root)
        addIQQSoil(on: root)
        addIQQCloth(on: root)
        addIQQBase(on: root)
        addIQQShadow(on: root)
        polishSoftMedalPegBarnMossCrestMaterials(on: root)
    }

    private static func addIQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQQStems(on root: SCNNode) {
        if root.childNode(withName: "htIQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQQBees(on root: SCNNode) {
        if root.childNode(withName: "htIQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQQDew(on root: SCNNode) {
        if root.childNode(withName: "htIQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQQStone(on root: SCNNode) {
        if root.childNode(withName: "htIQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQQBase(on root: SCNNode) {
        if root.childNode(withName: "htIQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
