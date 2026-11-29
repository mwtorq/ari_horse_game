import SceneKit
import UIKit

/// Soft HT SoftMartingaleRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXQBlooms(on: root)
        addHXQStems(on: root)
        addHXQLeaves(on: root)
        addHXQBees(on: root)
        addHXQDew(on: root)
        addHXQGrass(on: root)
        addHXQButterfly(on: root)
        addHXQStone(on: root)
        addHXQSoil(on: root)
        addHXQCloth(on: root)
        addHXQBase(on: root)
        addHXQShadow(on: root)
        polishSoftMartingaleRingMossCrestMaterials(on: root)
    }

    private static func addHXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXQStems(on root: SCNNode) {
        if root.childNode(withName: "htHXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXQBees(on root: SCNNode) {
        if root.childNode(withName: "htHXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXQDew(on root: SCNNode) {
        if root.childNode(withName: "htHXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXQStone(on root: SCNNode) {
        if root.childNode(withName: "htHXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXQBase(on root: SCNNode) {
        if root.childNode(withName: "htHXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
