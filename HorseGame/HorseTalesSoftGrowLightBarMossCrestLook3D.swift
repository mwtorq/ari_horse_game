import SceneKit
import UIKit

/// Soft HT SoftGrowLightBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrowLightBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPIBlooms(on: root)
        addDPIStems(on: root)
        addDPILeaves(on: root)
        addDPIBees(on: root)
        addDPIDew(on: root)
        addDPIGrass(on: root)
        addDPIButterfly(on: root)
        addDPIStone(on: root)
        addDPISoil(on: root)
        addDPICloth(on: root)
        addDPIBase(on: root)
        addDPIShadow(on: root)
        polishSoftGrowLightBarMossCrestMaterials(on: root)
    }

    private static func addDPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrowLightBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPIStems(on root: SCNNode) {
        if root.childNode(withName: "htDPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrowLightBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrowLightBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPIBees(on root: SCNNode) {
        if root.childNode(withName: "htDPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrowLightBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPIDew(on root: SCNNode) {
        if root.childNode(withName: "htDPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrowLightBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrowLightBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrowLightBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPIStone(on root: SCNNode) {
        if root.childNode(withName: "htDPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrowLightBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPISoil(on root: SCNNode) {
        if root.childNode(withName: "htDPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrowLightBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPICloth(on root: SCNNode) {
        if root.childNode(withName: "htDPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrowLightBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPIBase(on root: SCNNode) {
        if root.childNode(withName: "htDPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrowLightBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrowLightBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrowLightBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
