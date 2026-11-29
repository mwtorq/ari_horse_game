import SceneKit
import UIKit

/// Soft HT SoftBlanketRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQYBlooms(on: root)
        addFQYStems(on: root)
        addFQYLeaves(on: root)
        addFQYBees(on: root)
        addFQYDew(on: root)
        addFQYGrass(on: root)
        addFQYButterfly(on: root)
        addFQYStone(on: root)
        addFQYSoil(on: root)
        addFQYCloth(on: root)
        addFQYBase(on: root)
        addFQYShadow(on: root)
        polishSoftBlanketRackBarnMossCrestMaterials(on: root)
    }

    private static func addFQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQYStems(on root: SCNNode) {
        if root.childNode(withName: "htFQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQYBees(on root: SCNNode) {
        if root.childNode(withName: "htFQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQYDew(on root: SCNNode) {
        if root.childNode(withName: "htFQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQYStone(on root: SCNNode) {
        if root.childNode(withName: "htFQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQYBase(on root: SCNNode) {
        if root.childNode(withName: "htFQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
