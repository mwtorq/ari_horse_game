import SceneKit
import UIKit

/// Soft HT SoftTwecoConnectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwecoConnectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIMBlooms(on: root)
        addEIMStems(on: root)
        addEIMLeaves(on: root)
        addEIMBees(on: root)
        addEIMDew(on: root)
        addEIMGrass(on: root)
        addEIMButterfly(on: root)
        addEIMStone(on: root)
        addEIMSoil(on: root)
        addEIMCloth(on: root)
        addEIMBase(on: root)
        addEIMShadow(on: root)
        polishSoftTwecoConnectorMossCrestMaterials(on: root)
    }

    private static func addEIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwecoConnectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIMStems(on root: SCNNode) {
        if root.childNode(withName: "htEIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwecoConnectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwecoConnectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIMBees(on root: SCNNode) {
        if root.childNode(withName: "htEIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwecoConnectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIMDew(on root: SCNNode) {
        if root.childNode(withName: "htEIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwecoConnectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwecoConnectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwecoConnectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIMStone(on root: SCNNode) {
        if root.childNode(withName: "htEIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwecoConnectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwecoConnectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwecoConnectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIMBase(on root: SCNNode) {
        if root.childNode(withName: "htEIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwecoConnectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwecoConnectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwecoConnectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
