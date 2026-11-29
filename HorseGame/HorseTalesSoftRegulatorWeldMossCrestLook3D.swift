import SceneKit
import UIKit

/// Soft HT SoftRegulatorWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRegulatorWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIGBlooms(on: root)
        addEIGStems(on: root)
        addEIGLeaves(on: root)
        addEIGBees(on: root)
        addEIGDew(on: root)
        addEIGGrass(on: root)
        addEIGButterfly(on: root)
        addEIGStone(on: root)
        addEIGSoil(on: root)
        addEIGCloth(on: root)
        addEIGBase(on: root)
        addEIGShadow(on: root)
        polishSoftRegulatorWeldMossCrestMaterials(on: root)
    }

    private static func addEIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRegulatorWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIGStems(on root: SCNNode) {
        if root.childNode(withName: "htEIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRegulatorWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRegulatorWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIGBees(on root: SCNNode) {
        if root.childNode(withName: "htEIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRegulatorWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIGDew(on root: SCNNode) {
        if root.childNode(withName: "htEIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRegulatorWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRegulatorWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRegulatorWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIGStone(on root: SCNNode) {
        if root.childNode(withName: "htEIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRegulatorWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRegulatorWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRegulatorWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIGBase(on root: SCNNode) {
        if root.childNode(withName: "htEIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRegulatorWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRegulatorWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRegulatorWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
