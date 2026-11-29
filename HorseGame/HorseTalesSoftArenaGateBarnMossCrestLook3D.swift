import SceneKit
import UIKit

/// Soft HT SoftArenaGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWSBlooms(on: root)
        addFWSStems(on: root)
        addFWSLeaves(on: root)
        addFWSBees(on: root)
        addFWSDew(on: root)
        addFWSGrass(on: root)
        addFWSButterfly(on: root)
        addFWSStone(on: root)
        addFWSSoil(on: root)
        addFWSCloth(on: root)
        addFWSBase(on: root)
        addFWSShadow(on: root)
        polishSoftArenaGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWSStems(on root: SCNNode) {
        if root.childNode(withName: "htFWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWSBees(on root: SCNNode) {
        if root.childNode(withName: "htFWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWSDew(on root: SCNNode) {
        if root.childNode(withName: "htFWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWSStone(on root: SCNNode) {
        if root.childNode(withName: "htFWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWSBase(on root: SCNNode) {
        if root.childNode(withName: "htFWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
