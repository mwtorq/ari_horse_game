import SceneKit
import UIKit

/// Soft HT SoftBrussels accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrusselsLook3D {

    static func applyAll(on root: SCNNode) {{
        addBrsBlooms(on: root)
        addBrsStems(on: root)
        addBrsLeaves(on: root)
        addBrsBees(on: root)
        addBrsDew(on: root)
        addBrsGrass(on: root)
        addBrsButterfly(on: root)
        addBrsStone(on: root)
        addBrsSoil(on: root)
        addBrsCloth(on: root)
        addBrsBase(on: root)
        addBrsShadow(on: root)
        polishSoftBrusselsMaterials(on: root)
    }

    private static func addBrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrusselsBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrsStems(on root: SCNNode) {
        if root.childNode(withName: "htBrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrusselsStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrusselsLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrsBees(on root: SCNNode) {
        if root.childNode(withName: "htBrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrusselsBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrsDew(on root: SCNNode) {
        if root.childNode(withName: "htBrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrusselsDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrusselsGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrusselsButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrsStone(on root: SCNNode) {
        if root.childNode(withName: "htBrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrusselsStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrusselsSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrusselsCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrsBase(on root: SCNNode) {
        if root.childNode(withName: "htBrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrusselsBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrusselsShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrusselsMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
