import SceneKit
import UIKit

/// Soft HT SoftBridleLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOOBlooms(on: root)
        addHOOStems(on: root)
        addHOOLeaves(on: root)
        addHOOBees(on: root)
        addHOODew(on: root)
        addHOOGrass(on: root)
        addHOOButterfly(on: root)
        addHOOStone(on: root)
        addHOOSoil(on: root)
        addHOOCloth(on: root)
        addHOOBase(on: root)
        addHOOShadow(on: root)
        polishSoftBridleLabelMossCrestMaterials(on: root)
    }

    private static func addHOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOOStems(on root: SCNNode) {
        if root.childNode(withName: "htHOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOOBees(on root: SCNNode) {
        if root.childNode(withName: "htHOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOODew(on root: SCNNode) {
        if root.childNode(withName: "htHOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOOStone(on root: SCNNode) {
        if root.childNode(withName: "htHOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOOBase(on root: SCNNode) {
        if root.childNode(withName: "htHOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
