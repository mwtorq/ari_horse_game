import SceneKit
import UIKit

/// Soft HT SoftPlayasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlayasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYieBlooms(on: root)
        addYieStems(on: root)
        addYieLeaves(on: root)
        addYieBees(on: root)
        addYieDew(on: root)
        addYieGrass(on: root)
        addYieButterfly(on: root)
        addYieStone(on: root)
        addYieSoil(on: root)
        addYieCloth(on: root)
        addYieBase(on: root)
        addYieShadow(on: root)
        polishSoftPlayasMossCrestMaterials(on: root)
    }

    private static func addYieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlayasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYieStems(on root: SCNNode) {
        if root.childNode(withName: "htYieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlayasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlayasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYieBees(on root: SCNNode) {
        if root.childNode(withName: "htYieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlayasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYieDew(on root: SCNNode) {
        if root.childNode(withName: "htYieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlayasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYieGrass(on root: SCNNode) {
        if root.childNode(withName: "htYieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlayasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlayasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYieStone(on root: SCNNode) {
        if root.childNode(withName: "htYieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlayasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYieSoil(on root: SCNNode) {
        if root.childNode(withName: "htYieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlayasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYieCloth(on root: SCNNode) {
        if root.childNode(withName: "htYieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlayasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYieBase(on root: SCNNode) {
        if root.childNode(withName: "htYieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlayasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYieShadow(on root: SCNNode) {
        if root.childNode(withName: "htYieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYieShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlayasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlayasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
