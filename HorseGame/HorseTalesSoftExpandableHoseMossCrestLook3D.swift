import SceneKit
import UIKit

/// Soft HT SoftExpandableHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExpandableHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNIBlooms(on: root)
        addDNIStems(on: root)
        addDNILeaves(on: root)
        addDNIBees(on: root)
        addDNIDew(on: root)
        addDNIGrass(on: root)
        addDNIButterfly(on: root)
        addDNIStone(on: root)
        addDNISoil(on: root)
        addDNICloth(on: root)
        addDNIBase(on: root)
        addDNIShadow(on: root)
        polishSoftExpandableHoseMossCrestMaterials(on: root)
    }

    private static func addDNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softExpandableHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNIStems(on root: SCNNode) {
        if root.childNode(withName: "htDNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softExpandableHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softExpandableHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNIBees(on root: SCNNode) {
        if root.childNode(withName: "htDNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softExpandableHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNIDew(on root: SCNNode) {
        if root.childNode(withName: "htDNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softExpandableHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softExpandableHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softExpandableHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNIStone(on root: SCNNode) {
        if root.childNode(withName: "htDNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softExpandableHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNISoil(on root: SCNNode) {
        if root.childNode(withName: "htDNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExpandableHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNICloth(on root: SCNNode) {
        if root.childNode(withName: "htDNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExpandableHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNIBase(on root: SCNNode) {
        if root.childNode(withName: "htDNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExpandableHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExpandableHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExpandableHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
