import SceneKit
import UIKit

/// Soft HT SoftIodineForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIodineForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAQBlooms(on: root)
        addFAQStems(on: root)
        addFAQLeaves(on: root)
        addFAQBees(on: root)
        addFAQDew(on: root)
        addFAQGrass(on: root)
        addFAQButterfly(on: root)
        addFAQStone(on: root)
        addFAQSoil(on: root)
        addFAQCloth(on: root)
        addFAQBase(on: root)
        addFAQShadow(on: root)
        polishSoftIodineForgeMossCrestMaterials(on: root)
    }

    private static func addFAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softIodineForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAQStems(on root: SCNNode) {
        if root.childNode(withName: "htFAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softIodineForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softIodineForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAQBees(on root: SCNNode) {
        if root.childNode(withName: "htFAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softIodineForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAQDew(on root: SCNNode) {
        if root.childNode(withName: "htFAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softIodineForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softIodineForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softIodineForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAQStone(on root: SCNNode) {
        if root.childNode(withName: "htFAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softIodineForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAQBase(on root: SCNNode) {
        if root.childNode(withName: "htFAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIodineForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
