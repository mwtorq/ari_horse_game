import SceneKit
import UIKit

/// Soft HT SoftHoodRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoodRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHCBlooms(on: root)
        addFHCStems(on: root)
        addFHCLeaves(on: root)
        addFHCBees(on: root)
        addFHCDew(on: root)
        addFHCGrass(on: root)
        addFHCButterfly(on: root)
        addFHCStone(on: root)
        addFHCSoil(on: root)
        addFHCCloth(on: root)
        addFHCBase(on: root)
        addFHCShadow(on: root)
        polishSoftHoodRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoodRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHCStems(on root: SCNNode) {
        if root.childNode(withName: "htFHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoodRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoodRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHCBees(on root: SCNNode) {
        if root.childNode(withName: "htFHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoodRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHCDew(on root: SCNNode) {
        if root.childNode(withName: "htFHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoodRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoodRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoodRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHCStone(on root: SCNNode) {
        if root.childNode(withName: "htFHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoodRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoodRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoodRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHCBase(on root: SCNNode) {
        if root.childNode(withName: "htFHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoodRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoodRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoodRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
