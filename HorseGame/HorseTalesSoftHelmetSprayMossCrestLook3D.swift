import SceneKit
import UIKit

/// Soft HT SoftHelmetSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICYBlooms(on: root)
        addICYStems(on: root)
        addICYLeaves(on: root)
        addICYBees(on: root)
        addICYDew(on: root)
        addICYGrass(on: root)
        addICYButterfly(on: root)
        addICYStone(on: root)
        addICYSoil(on: root)
        addICYCloth(on: root)
        addICYBase(on: root)
        addICYShadow(on: root)
        polishSoftHelmetSprayMossCrestMaterials(on: root)
    }

    private static func addICYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICYStems(on root: SCNNode) {
        if root.childNode(withName: "htICYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICYBees(on root: SCNNode) {
        if root.childNode(withName: "htICYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICYDew(on root: SCNNode) {
        if root.childNode(withName: "htICYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICYGrass(on root: SCNNode) {
        if root.childNode(withName: "htICYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICYStone(on root: SCNNode) {
        if root.childNode(withName: "htICYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICYSoil(on root: SCNNode) {
        if root.childNode(withName: "htICYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICYCloth(on root: SCNNode) {
        if root.childNode(withName: "htICYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICYBase(on root: SCNNode) {
        if root.childNode(withName: "htICYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICYShadow(on root: SCNNode) {
        if root.childNode(withName: "htICYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
