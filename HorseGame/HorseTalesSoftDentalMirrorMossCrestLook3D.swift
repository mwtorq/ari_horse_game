import SceneKit
import UIKit

/// Soft HT SoftDentalMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMQBlooms(on: root)
        addCMQStems(on: root)
        addCMQLeaves(on: root)
        addCMQBees(on: root)
        addCMQDew(on: root)
        addCMQGrass(on: root)
        addCMQButterfly(on: root)
        addCMQStone(on: root)
        addCMQSoil(on: root)
        addCMQCloth(on: root)
        addCMQBase(on: root)
        addCMQShadow(on: root)
        polishSoftDentalMirrorMossCrestMaterials(on: root)
    }

    private static func addCMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMQStems(on root: SCNNode) {
        if root.childNode(withName: "htCMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMQBees(on root: SCNNode) {
        if root.childNode(withName: "htCMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMQDew(on root: SCNNode) {
        if root.childNode(withName: "htCMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMQStone(on root: SCNNode) {
        if root.childNode(withName: "htCMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDentalMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDentalMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMQBase(on root: SCNNode) {
        if root.childNode(withName: "htCMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDentalMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDentalMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
