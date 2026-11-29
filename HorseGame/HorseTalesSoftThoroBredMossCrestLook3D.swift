import SceneKit
import UIKit

/// Soft HT SoftThoroBredMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThoroBredMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHIBlooms(on: root)
        addCHIStems(on: root)
        addCHILeaves(on: root)
        addCHIBees(on: root)
        addCHIDew(on: root)
        addCHIGrass(on: root)
        addCHIButterfly(on: root)
        addCHIStone(on: root)
        addCHISoil(on: root)
        addCHICloth(on: root)
        addCHIBase(on: root)
        addCHIShadow(on: root)
        polishSoftThoroBredMossCrestMaterials(on: root)
    }

    private static func addCHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThoroBredMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHIStems(on root: SCNNode) {
        if root.childNode(withName: "htCHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThoroBredMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThoroBredMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHIBees(on root: SCNNode) {
        if root.childNode(withName: "htCHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThoroBredMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHIDew(on root: SCNNode) {
        if root.childNode(withName: "htCHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThoroBredMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThoroBredMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThoroBredMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHIStone(on root: SCNNode) {
        if root.childNode(withName: "htCHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThoroBredMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHISoil(on root: SCNNode) {
        if root.childNode(withName: "htCHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThoroBredMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHICloth(on root: SCNNode) {
        if root.childNode(withName: "htCHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThoroBredMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHIBase(on root: SCNNode) {
        if root.childNode(withName: "htCHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThoroBredMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThoroBredMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThoroBredMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
