import SceneKit
import UIKit

/// Soft HT SoftBucklePinBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBucklePinBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPLBlooms(on: root)
        addKPLStems(on: root)
        addKPLLeaves(on: root)
        addKPLBees(on: root)
        addKPLDew(on: root)
        addKPLGrass(on: root)
        addKPLButterfly(on: root)
        addKPLStone(on: root)
        addKPLSoil(on: root)
        addKPLCloth(on: root)
        addKPLBase(on: root)
        addKPLShadow(on: root)
        polishSoftBucklePinBarMossCrestMaterials(on: root)
    }

    private static func addKPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBucklePinBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPLStems(on root: SCNNode) {
        if root.childNode(withName: "htKPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBucklePinBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBucklePinBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPLBees(on root: SCNNode) {
        if root.childNode(withName: "htKPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBucklePinBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPLDew(on root: SCNNode) {
        if root.childNode(withName: "htKPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBucklePinBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBucklePinBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBucklePinBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPLStone(on root: SCNNode) {
        if root.childNode(withName: "htKPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBucklePinBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucklePinBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucklePinBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPLBase(on root: SCNNode) {
        if root.childNode(withName: "htKPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucklePinBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucklePinBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBucklePinBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
