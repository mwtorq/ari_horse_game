import SceneKit
import UIKit

/// Soft HT SoftFoalingHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalingHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNIBlooms(on: root)
        addCNIStems(on: root)
        addCNILeaves(on: root)
        addCNIBees(on: root)
        addCNIDew(on: root)
        addCNIGrass(on: root)
        addCNIButterfly(on: root)
        addCNIStone(on: root)
        addCNISoil(on: root)
        addCNICloth(on: root)
        addCNIBase(on: root)
        addCNIShadow(on: root)
        polishSoftFoalingHobbleMossCrestMaterials(on: root)
    }

    private static func addCNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalingHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNIStems(on root: SCNNode) {
        if root.childNode(withName: "htCNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalingHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalingHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNIBees(on root: SCNNode) {
        if root.childNode(withName: "htCNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalingHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNIDew(on root: SCNNode) {
        if root.childNode(withName: "htCNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalingHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalingHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalingHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNIStone(on root: SCNNode) {
        if root.childNode(withName: "htCNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalingHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNISoil(on root: SCNNode) {
        if root.childNode(withName: "htCNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalingHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNICloth(on root: SCNNode) {
        if root.childNode(withName: "htCNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalingHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNIBase(on root: SCNNode) {
        if root.childNode(withName: "htCNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalingHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalingHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalingHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
