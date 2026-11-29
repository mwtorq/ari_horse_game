import SceneKit
import UIKit

/// Soft HT SoftTarpClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTarpClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHIBlooms(on: root)
        addDHIStems(on: root)
        addDHILeaves(on: root)
        addDHIBees(on: root)
        addDHIDew(on: root)
        addDHIGrass(on: root)
        addDHIButterfly(on: root)
        addDHIStone(on: root)
        addDHISoil(on: root)
        addDHICloth(on: root)
        addDHIBase(on: root)
        addDHIShadow(on: root)
        polishSoftTarpClipMossCrestMaterials(on: root)
    }

    private static func addDHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTarpClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHIStems(on root: SCNNode) {
        if root.childNode(withName: "htDHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTarpClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTarpClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHIBees(on root: SCNNode) {
        if root.childNode(withName: "htDHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTarpClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHIDew(on root: SCNNode) {
        if root.childNode(withName: "htDHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTarpClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTarpClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTarpClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHIStone(on root: SCNNode) {
        if root.childNode(withName: "htDHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTarpClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHISoil(on root: SCNNode) {
        if root.childNode(withName: "htDHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTarpClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHICloth(on root: SCNNode) {
        if root.childNode(withName: "htDHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTarpClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHIBase(on root: SCNNode) {
        if root.childNode(withName: "htDHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTarpClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTarpClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTarpClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
