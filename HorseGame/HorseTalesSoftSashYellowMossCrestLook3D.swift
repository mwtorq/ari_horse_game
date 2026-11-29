import SceneKit
import UIKit

/// Soft HT SoftSashYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISOBlooms(on: root)
        addISOStems(on: root)
        addISOLeaves(on: root)
        addISOBees(on: root)
        addISODew(on: root)
        addISOGrass(on: root)
        addISOButterfly(on: root)
        addISOStone(on: root)
        addISOSoil(on: root)
        addISOCloth(on: root)
        addISOBase(on: root)
        addISOShadow(on: root)
        polishSoftSashYellowMossCrestMaterials(on: root)
    }

    private static func addISOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISOStems(on root: SCNNode) {
        if root.childNode(withName: "htISOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISOBees(on root: SCNNode) {
        if root.childNode(withName: "htISOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISODew(on root: SCNNode) {
        if root.childNode(withName: "htISODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISOGrass(on root: SCNNode) {
        if root.childNode(withName: "htISOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISOStone(on root: SCNNode) {
        if root.childNode(withName: "htISOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISOSoil(on root: SCNNode) {
        if root.childNode(withName: "htISOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISOCloth(on root: SCNNode) {
        if root.childNode(withName: "htISOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISOBase(on root: SCNNode) {
        if root.childNode(withName: "htISOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISOShadow(on root: SCNNode) {
        if root.childNode(withName: "htISOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
