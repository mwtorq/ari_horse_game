import SceneKit
import UIKit

/// Soft HT SoftPlatformFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlatformFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSLBlooms(on: root)
        addDSLStems(on: root)
        addDSLLeaves(on: root)
        addDSLBees(on: root)
        addDSLDew(on: root)
        addDSLGrass(on: root)
        addDSLButterfly(on: root)
        addDSLStone(on: root)
        addDSLSoil(on: root)
        addDSLCloth(on: root)
        addDSLBase(on: root)
        addDSLShadow(on: root)
        polishSoftPlatformFeederMossCrestMaterials(on: root)
    }

    private static func addDSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlatformFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSLStems(on root: SCNNode) {
        if root.childNode(withName: "htDSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlatformFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlatformFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSLBees(on root: SCNNode) {
        if root.childNode(withName: "htDSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlatformFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSLDew(on root: SCNNode) {
        if root.childNode(withName: "htDSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlatformFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlatformFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlatformFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSLStone(on root: SCNNode) {
        if root.childNode(withName: "htDSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlatformFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlatformFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlatformFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSLBase(on root: SCNNode) {
        if root.childNode(withName: "htDSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlatformFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlatformFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlatformFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
