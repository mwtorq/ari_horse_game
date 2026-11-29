import SceneKit
import UIKit

/// Soft HT SoftContouredPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftContouredPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUGBlooms(on: root)
        addBUGStems(on: root)
        addBUGLeaves(on: root)
        addBUGBees(on: root)
        addBUGDew(on: root)
        addBUGGrass(on: root)
        addBUGButterfly(on: root)
        addBUGStone(on: root)
        addBUGSoil(on: root)
        addBUGCloth(on: root)
        addBUGBase(on: root)
        addBUGShadow(on: root)
        polishSoftContouredPadMossCrestMaterials(on: root)
    }

    private static func addBUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softContouredPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUGStems(on root: SCNNode) {
        if root.childNode(withName: "htBUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softContouredPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softContouredPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUGBees(on root: SCNNode) {
        if root.childNode(withName: "htBUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softContouredPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUGDew(on root: SCNNode) {
        if root.childNode(withName: "htBUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softContouredPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softContouredPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softContouredPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUGStone(on root: SCNNode) {
        if root.childNode(withName: "htBUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softContouredPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContouredPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContouredPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUGBase(on root: SCNNode) {
        if root.childNode(withName: "htBUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContouredPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContouredPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftContouredPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
