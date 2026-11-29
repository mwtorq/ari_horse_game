import SceneKit
import UIKit

/// Soft HT SoftBadgeTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMQBlooms(on: root)
        addJMQStems(on: root)
        addJMQLeaves(on: root)
        addJMQBees(on: root)
        addJMQDew(on: root)
        addJMQGrass(on: root)
        addJMQButterfly(on: root)
        addJMQStone(on: root)
        addJMQSoil(on: root)
        addJMQCloth(on: root)
        addJMQBase(on: root)
        addJMQShadow(on: root)
        polishSoftBadgeTagBarnMossCrestMaterials(on: root)
    }

    private static func addJMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMQStems(on root: SCNNode) {
        if root.childNode(withName: "htJMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMQBees(on root: SCNNode) {
        if root.childNode(withName: "htJMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMQDew(on root: SCNNode) {
        if root.childNode(withName: "htJMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMQStone(on root: SCNNode) {
        if root.childNode(withName: "htJMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMQBase(on root: SCNNode) {
        if root.childNode(withName: "htJMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
