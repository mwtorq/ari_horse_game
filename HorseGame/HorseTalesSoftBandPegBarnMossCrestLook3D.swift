import SceneKit
import UIKit

/// Soft HT SoftBandPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMQBlooms(on: root)
        addKMQStems(on: root)
        addKMQLeaves(on: root)
        addKMQBees(on: root)
        addKMQDew(on: root)
        addKMQGrass(on: root)
        addKMQButterfly(on: root)
        addKMQStone(on: root)
        addKMQSoil(on: root)
        addKMQCloth(on: root)
        addKMQBase(on: root)
        addKMQShadow(on: root)
        polishSoftBandPegBarnMossCrestMaterials(on: root)
    }

    private static func addKMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMQStems(on root: SCNNode) {
        if root.childNode(withName: "htKMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMQBees(on root: SCNNode) {
        if root.childNode(withName: "htKMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMQDew(on root: SCNNode) {
        if root.childNode(withName: "htKMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMQStone(on root: SCNNode) {
        if root.childNode(withName: "htKMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMQBase(on root: SCNNode) {
        if root.childNode(withName: "htKMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
