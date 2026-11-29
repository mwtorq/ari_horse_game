import SceneKit
import UIKit

/// Soft HT SoftBarnMartinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnMartinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHLBlooms(on: root)
        addBHLStems(on: root)
        addBHLLeaves(on: root)
        addBHLBees(on: root)
        addBHLDew(on: root)
        addBHLGrass(on: root)
        addBHLButterfly(on: root)
        addBHLStone(on: root)
        addBHLSoil(on: root)
        addBHLCloth(on: root)
        addBHLBase(on: root)
        addBHLShadow(on: root)
        polishSoftBarnMartinMossCrestMaterials(on: root)
    }

    private static func addBHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnMartinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHLStems(on root: SCNNode) {
        if root.childNode(withName: "htBHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnMartinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnMartinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHLBees(on root: SCNNode) {
        if root.childNode(withName: "htBHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnMartinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHLDew(on root: SCNNode) {
        if root.childNode(withName: "htBHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnMartinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnMartinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnMartinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHLStone(on root: SCNNode) {
        if root.childNode(withName: "htBHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnMartinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnMartinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnMartinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHLBase(on root: SCNNode) {
        if root.childNode(withName: "htBHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnMartinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnMartinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnMartinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
