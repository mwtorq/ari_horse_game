import SceneKit
import UIKit

/// Soft HT SoftSorrelLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorrelLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSslBlooms(on: root)
        addSslStems(on: root)
        addSslLeaves(on: root)
        addSslBees(on: root)
        addSslDew(on: root)
        addSslGrass(on: root)
        addSslButterfly(on: root)
        addSslStone(on: root)
        addSslSoil(on: root)
        addSslCloth(on: root)
        addSslBase(on: root)
        addSslShadow(on: root)
        polishSoftSorrelLeafMaterials(on: root)
    }

    private static func addSslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorrelLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSslStems(on root: SCNNode) {
        if root.childNode(withName: "htSslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorrelLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorrelLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSslBees(on root: SCNNode) {
        if root.childNode(withName: "htSslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorrelLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSslDew(on root: SCNNode) {
        if root.childNode(withName: "htSslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorrelLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSslGrass(on root: SCNNode) {
        if root.childNode(withName: "htSslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorrelLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorrelLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSslStone(on root: SCNNode) {
        if root.childNode(withName: "htSslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorrelLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSslSoil(on root: SCNNode) {
        if root.childNode(withName: "htSslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSslCloth(on root: SCNNode) {
        if root.childNode(withName: "htSslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSslBase(on root: SCNNode) {
        if root.childNode(withName: "htSslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSslShadow(on root: SCNNode) {
        if root.childNode(withName: "htSslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSslShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorrelLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
