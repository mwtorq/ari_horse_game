import SceneKit
import UIKit

/// Soft HT SoftAsparagus accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsparagusLook3D {

    static func applyAll(on root: SCNNode) {{
        addAsgBlooms(on: root)
        addAsgStems(on: root)
        addAsgLeaves(on: root)
        addAsgBees(on: root)
        addAsgDew(on: root)
        addAsgGrass(on: root)
        addAsgButterfly(on: root)
        addAsgStone(on: root)
        addAsgSoil(on: root)
        addAsgCloth(on: root)
        addAsgBase(on: root)
        addAsgShadow(on: root)
        polishSoftAsparagusMaterials(on: root)
    }

    private static func addAsgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsparagusBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsgStems(on root: SCNNode) {
        if root.childNode(withName: "htAsgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsparagusStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsparagusLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsgBees(on root: SCNNode) {
        if root.childNode(withName: "htAsgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsparagusBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsgDew(on root: SCNNode) {
        if root.childNode(withName: "htAsgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsparagusDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsgGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsparagusGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsparagusButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsgStone(on root: SCNNode) {
        if root.childNode(withName: "htAsgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsparagusStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsgSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsparagusSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsgCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsparagusCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsgBase(on root: SCNNode) {
        if root.childNode(withName: "htAsgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsparagusBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsgShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsparagusShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsparagusMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
