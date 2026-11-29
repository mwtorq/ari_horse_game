import SceneKit
import UIKit

/// Soft HT SoftRadiatorHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadiatorHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCROBlooms(on: root)
        addCROStems(on: root)
        addCROLeaves(on: root)
        addCROBees(on: root)
        addCRODew(on: root)
        addCROGrass(on: root)
        addCROButterfly(on: root)
        addCROStone(on: root)
        addCROSoil(on: root)
        addCROCloth(on: root)
        addCROBase(on: root)
        addCROShadow(on: root)
        polishSoftRadiatorHoseMossCrestMaterials(on: root)
    }

    private static func addCROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadiatorHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCROStems(on root: SCNNode) {
        if root.childNode(withName: "htCROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadiatorHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadiatorHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCROBees(on root: SCNNode) {
        if root.childNode(withName: "htCROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadiatorHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRODew(on root: SCNNode) {
        if root.childNode(withName: "htCRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadiatorHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCROGrass(on root: SCNNode) {
        if root.childNode(withName: "htCROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadiatorHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadiatorHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCROStone(on root: SCNNode) {
        if root.childNode(withName: "htCROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadiatorHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCROSoil(on root: SCNNode) {
        if root.childNode(withName: "htCROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRadiatorHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCROCloth(on root: SCNNode) {
        if root.childNode(withName: "htCROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRadiatorHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCROBase(on root: SCNNode) {
        if root.childNode(withName: "htCROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRadiatorHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCROShadow(on root: SCNNode) {
        if root.childNode(withName: "htCROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCROShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRadiatorHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadiatorHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
