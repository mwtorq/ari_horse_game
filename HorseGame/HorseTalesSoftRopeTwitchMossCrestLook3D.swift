import SceneKit
import UIKit

/// Soft HT SoftRopeTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRopeTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMYBlooms(on: root)
        addCMYStems(on: root)
        addCMYLeaves(on: root)
        addCMYBees(on: root)
        addCMYDew(on: root)
        addCMYGrass(on: root)
        addCMYButterfly(on: root)
        addCMYStone(on: root)
        addCMYSoil(on: root)
        addCMYCloth(on: root)
        addCMYBase(on: root)
        addCMYShadow(on: root)
        polishSoftRopeTwitchMossCrestMaterials(on: root)
    }

    private static func addCMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRopeTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMYStems(on root: SCNNode) {
        if root.childNode(withName: "htCMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRopeTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRopeTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMYBees(on root: SCNNode) {
        if root.childNode(withName: "htCMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRopeTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMYDew(on root: SCNNode) {
        if root.childNode(withName: "htCMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRopeTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRopeTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRopeTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMYStone(on root: SCNNode) {
        if root.childNode(withName: "htCMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRopeTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRopeTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRopeTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMYBase(on root: SCNNode) {
        if root.childNode(withName: "htCMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRopeTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRopeTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRopeTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
