import SceneKit
import UIKit

/// Soft HT SoftBroccoli accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroccoliLook3D {

    static func applyAll(on root: SCNNode) {{
        addBrcBlooms(on: root)
        addBrcStems(on: root)
        addBrcLeaves(on: root)
        addBrcBees(on: root)
        addBrcDew(on: root)
        addBrcGrass(on: root)
        addBrcButterfly(on: root)
        addBrcStone(on: root)
        addBrcSoil(on: root)
        addBrcCloth(on: root)
        addBrcBase(on: root)
        addBrcShadow(on: root)
        polishSoftBroccoliMaterials(on: root)
    }

    private static func addBrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroccoliBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrcStems(on root: SCNNode) {
        if root.childNode(withName: "htBrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroccoliStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroccoliLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrcBees(on root: SCNNode) {
        if root.childNode(withName: "htBrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroccoliBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrcDew(on root: SCNNode) {
        if root.childNode(withName: "htBrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroccoliDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroccoliGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroccoliButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrcStone(on root: SCNNode) {
        if root.childNode(withName: "htBrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroccoliStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBroccoliSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBroccoliCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrcBase(on root: SCNNode) {
        if root.childNode(withName: "htBrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBroccoliBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBroccoliShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroccoliMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
