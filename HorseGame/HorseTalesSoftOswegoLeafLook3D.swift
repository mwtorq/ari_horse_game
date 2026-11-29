import SceneKit
import UIKit

/// Soft HT SoftOswegoLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOswegoLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addOslBlooms(on: root)
        addOslStems(on: root)
        addOslLeaves(on: root)
        addOslBees(on: root)
        addOslDew(on: root)
        addOslGrass(on: root)
        addOslButterfly(on: root)
        addOslStone(on: root)
        addOslSoil(on: root)
        addOslCloth(on: root)
        addOslBase(on: root)
        addOslShadow(on: root)
        polishSoftOswegoLeafMaterials(on: root)
    }

    private static func addOslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOswegoLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOslStems(on root: SCNNode) {
        if root.childNode(withName: "htOslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOswegoLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOswegoLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOslBees(on root: SCNNode) {
        if root.childNode(withName: "htOslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOswegoLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOslDew(on root: SCNNode) {
        if root.childNode(withName: "htOslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOswegoLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOslGrass(on root: SCNNode) {
        if root.childNode(withName: "htOslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOswegoLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOswegoLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOslStone(on root: SCNNode) {
        if root.childNode(withName: "htOslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOswegoLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOslSoil(on root: SCNNode) {
        if root.childNode(withName: "htOslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOslCloth(on root: SCNNode) {
        if root.childNode(withName: "htOslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOslBase(on root: SCNNode) {
        if root.childNode(withName: "htOslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOslShadow(on root: SCNNode) {
        if root.childNode(withName: "htOslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOslShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOswegoLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
