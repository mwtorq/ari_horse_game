import SceneKit
import UIKit

/// Soft HT SoftToastRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToastRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWIBlooms(on: root)
        addDWIStems(on: root)
        addDWILeaves(on: root)
        addDWIBees(on: root)
        addDWIDew(on: root)
        addDWIGrass(on: root)
        addDWIButterfly(on: root)
        addDWIStone(on: root)
        addDWISoil(on: root)
        addDWICloth(on: root)
        addDWIBase(on: root)
        addDWIShadow(on: root)
        polishSoftToastRackMossCrestMaterials(on: root)
    }

    private static func addDWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softToastRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWIStems(on root: SCNNode) {
        if root.childNode(withName: "htDWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softToastRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softToastRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWIBees(on root: SCNNode) {
        if root.childNode(withName: "htDWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softToastRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWIDew(on root: SCNNode) {
        if root.childNode(withName: "htDWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softToastRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softToastRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softToastRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWIStone(on root: SCNNode) {
        if root.childNode(withName: "htDWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softToastRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWISoil(on root: SCNNode) {
        if root.childNode(withName: "htDWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToastRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWICloth(on root: SCNNode) {
        if root.childNode(withName: "htDWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToastRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWIBase(on root: SCNNode) {
        if root.childNode(withName: "htDWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToastRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToastRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToastRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
